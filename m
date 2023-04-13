From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: init at 12.0.4
Date: Thu, 13 Apr 2023 00:31:22 +0000
Message-ID: <225322.c1506140436@nixpkgs.nixlore.dev>
In-Reply-To: <225322@nixpkgs.nixlore.dev>
References: <225322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225322#issuecomment-1506140436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should probably be renamed to mullvad-browser-bin as it is using the binary release and not being build from source, similar to other firefox based browsers like tor-browser-bundle-bin, palemoon-bin and firefox-bin.

No, it shouldn't. We have meta.sourceProvonance for that. Firefox has a source and a binary variant which is the exception. All other packages which do not fall under that should be renamed and have their meta updated.

Also if there is no difference between binary and source than the binary variant should be dropped. This is not the case for Firefox.


Also how much different is this now to tor-browser? If we copy to much, we should try to reduce code duplication if easily possible.
