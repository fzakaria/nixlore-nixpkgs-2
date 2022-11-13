From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamtinkerlaunch: init at 11.11
Date: Sun, 13 Nov 2022 21:23:54 +0000
Message-ID: <200157.c1312825944@nixpkgs.nixlore.dev>
In-Reply-To: <200157@nixpkgs.nixlore.dev>
References: <200157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200157#issuecomment-1312825944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this also suffers from the `.xxx-wrapped` as arg0 bug, let me know what the canonical resolution to that is:
> 
> ```
> Tue 08 Nov 2022 12:42:17 UTC INFO - main - No arguments provided. See '.steamtinkerlaunch-wrapped --help' for possible command line parameters
> ```

The error message nearly suggests that you did not provide any arguments but you can change argv0 with the argv0 argument. See https://github.com/NixOS/nixpkgs/blob/d291728eee55d5befa60421e84fb3e78e0ccc284/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh for details
