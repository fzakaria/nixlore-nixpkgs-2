From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME_42_=E2=86=92_43?=
Date: Fri, 23 Sep 2022 15:02:45 +0000
Message-ID: <182618.c1256331515@nixpkgs.nixlore.dev>
In-Reply-To: <182618@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618#issuecomment-1256331515
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like something in Cinnamon crashes due to a schema file that was removed:

```
machine # [  955.684750] python3[7361]: Settings schema 'org.gnome.libgnomekbd.desktop' is not installed
```

**Edit:** Actually, it is just not being compiled.
