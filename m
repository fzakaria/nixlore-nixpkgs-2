From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphicsmagick: 1.3.38 -> 1.3.39
Date: Thu, 12 Jan 2023 15:50:56 +0000
Message-ID: <209831.c1380598324@nixpkgs.nixlore.dev>
In-Reply-To: <209831@nixpkgs.nixlore.dev>
References: <209831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209831#issuecomment-1380598324
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Security Fixes:
>
>    oss-fuzz: Several security fixes originating from oss-fuzz testing.
>    ALL: Replace strcpy() with strlcpy(), replace strcat() with strlcat(), replace sprintf() with snprintf(). Prefer using bounded string functions. This change is made for the purpose of increasing safety than to address any existing demonstrated concern.
