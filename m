From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedriver: init at 0.13.0-2
Date: Fri, 13 Oct 2023 08:36:45 +0000
Message-ID: <259753.rc1357957168@nixpkgs.nixlore.dev>
In-Reply-To: <259753.rc1357086819@nixpkgs.nixlore.dev>
References: <259753@nixpkgs.nixlore.dev> <259753.rc1357086819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259753#discussion_r1357957168
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/onedriver/default.nix b/pkgs/applications/networking/onedriver/default.nix

Well, `onedriver` is not a sync client per-se, it's more of a wrapper of the Graph REST APIs proposed by Microsoft in order to emulate the behavior of the real OneDrive client on Windows (the most notable difference between `onedriver` and `onedrive` is the On-Demand Files).
