From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2020.12.2 -> 2021.1.0 (+entourage)
Date: Thu, 07 Jan 2021 07:21:04 +0000
Message-ID: <108602.rc553149584@nixpkgs.nixlore.dev>
In-Reply-To: <108602.rc553143772@nixpkgs.nixlore.dev>
References: <108602@nixpkgs.nixlore.dev> <108602.rc553143772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108602#discussion_r553149584
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -176,6 +179,8 @@ in with py.pkgs; buildPythonApplication rec {
>      "test_cached_event_message"
>      # ValueError: count must be a positive integer (got 0)
>      "test_media_view"
> +    # AssertionError: len(events) == 1
> +    "test_error_posted_as_event"

Yeah, that sounds sensible. Will do!

There are so many tests that are failing and that I can't repro on my dev machines, it's a bit sad.
