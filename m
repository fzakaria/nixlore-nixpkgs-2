From: "tobtobxx" <tobtobxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing cursor theme in GNOME
Date: Thu, 19 Sep 2024 14:43:03 +0000
Message-ID: <140505.c2361204938@nixpkgs.nixlore.dev>
In-Reply-To: <140505@nixpkgs.nixlore.dev>
References: <140505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140505#issuecomment-2361204938
X-GitHub-Login: tobtobxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My icons were also messed up after switching from Plasma. This fixed it:
```
dconf reset /org/gnome/desktop/interface/icon-theme
```

(Just in case anyone has the same error.)
