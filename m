From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audacity: segmentation fault during startup
Date: Mon, 10 Aug 2020 04:27:11 +0000
Message-ID: <94865.c671156429@nixpkgs.nixlore.dev>
In-Reply-To: <94865@nixpkgs.nixlore.dev>
References: <94865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94865#issuecomment-671156429
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh @vcunat It sounds like a problem upgrading from wxGTK30 -> wxGTK31. I build audacity with the gtk3 variant and it launches fine for me:
```
(audacity.override {
    # Build with GTK3 for HiDPI scaling
    wxGTK31 = wxGTK31-gtk3;
})
```
