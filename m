From: "puppe" <puppe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin unable to find `ffprobe`
Date: Mon, 06 Feb 2023 08:26:45 +0000
Message-ID: <214722.c1418691823@nixpkgs.nixlore.dev>
In-Reply-To: <214722@nixpkgs.nixlore.dev>
References: <214722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214722#issuecomment-1418691823
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably the same issue as the following: https://github.com/NixOS/nixpkgs/issues/178123. See [this comment](https://github.com/NixOS/nixpkgs/issues/178123#issuecomment-1159814884) for the solution. You need to clear the path to ffmpeg in the UI, and then save your settings. Afterwards, Jellyfin should display and use the path that is already supplied to it via the --fmpeg command line option by the wrapper script with which Jellyfin is packaged in nixpkgs.
