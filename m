From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fractal crashes when displaying inline video
Date: Sat, 29 Aug 2020 16:16:26 +0000
Message-ID: <96618.c683310840@nixpkgs.nixlore.dev>
In-Reply-To: <96618@nixpkgs.nixlore.dev>
References: <96618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96618#issuecomment-683310840
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtksink is not build by default, you would need

```nix
(gst-plugins-good.override {
  gtkSupport = true;
})
```
