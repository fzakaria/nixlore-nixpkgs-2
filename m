From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] KDE-frameworks: 5.85 -> 5.86
Date: Fri, 24 Sep 2021 00:57:37 +0000
Message-ID: <137669.c926267133@nixpkgs.nixlore.dev>
In-Reply-To: <137669@nixpkgs.nixlore.dev>
References: <137669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137669#issuecomment-926267133
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `kded` does not [actually need](https://lxr.kde.org/source/frameworks/kded/CMakeLists.txt) `kinit`, which depends on `kio`. Let's see if this works.
