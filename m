From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoResize and autoFormat should use mount options x-systemd.makefs and x-systemd.growfs instead of custom units
Date: Fri, 21 Apr 2023 21:03:21 +0000
Message-ID: <165256.c1518333203@nixpkgs.nixlore.dev>
In-Reply-To: <165256@nixpkgs.nixlore.dev>
References: <165256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165256#issuecomment-1518333203
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Yea but we have custom services in stage 2 that should be replaced with the systemd utilities. [I have a commit here for it that I haven't tried to get merged yet](https://github.com/NixOS/nixpkgs/commit/bb0cd5d48ae7f4feb85848d7c42aa42185306ae3). The main differences are there's no way to do `formatOptions` and the set of resizable file systems is a little different.
