From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ostree errors: TLS support is not available
Date: Fri, 16 Apr 2021 20:16:52 +0000
Message-ID: <119634.c821537493@nixpkgs.nixlore.dev>
In-Reply-To: <119634@nixpkgs.nixlore.dev>
References: <119634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119634#issuecomment-821537493
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a problem with `GIO_MODULE_DIR` not getting set properly. Should we wrap the ostree binary?
