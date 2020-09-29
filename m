From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to use GravitDesigner on Nixos?
Date: Tue, 29 Sep 2020 13:44:45 +0000
Message-ID: <97337.c700713711@nixpkgs.nixlore.dev>
In-Reply-To: <97337@nixpkgs.nixlore.dev>
References: <97337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97337#issuecomment-700713711
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.designer.io/en/download/ has a download link with a zip and a snap link. The zip contains an AppImage

Closed source with a typical big ol' EULA

---

AFAIK you can either [wrap the AppImage yourself](https://nixos.org/manual/nixpkgs/stable/#sec-pkgs-appimageTools), or use `appimage-run` (this method worked for me but you'll need to actually test it by logging in and using it etc)

![image](https://user-images.githubusercontent.com/9866621/94566928-d5166f80-0262-11eb-98d3-51c367cb4b78.png)
