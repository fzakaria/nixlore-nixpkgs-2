From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liferea: 1.13.8 -> 1.13.9
Date: Tue, 26 Jul 2022 02:45:19 +0000
Message-ID: <182875.c1194929332@nixpkgs.nixlore.dev>
In-Reply-To: <182875@nixpkgs.nixlore.dev>
References: <182875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182875#issuecomment-1194929332
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This package seems to require something gnome keyring (maybe something else). When you execute the application, does it show a lot of messages like this?

liferea uses libsecret to store passwords.

According to the gnome wiki for [libsecret](https://wiki.gnome.org/Projects/Libsecret):

> libsecret is a library for storing and retrieving passwords and other secrets. It communicates with the "Secret Service" using D-Bus. gnome-keyring and ksecretservice are both implementations of a Secret Service.

It is an optional feature of liferea.

I was not seeing those messages because I have gnome-keyring enabled on my system. I suppose they can be ignored if you do not need passwords to access your feeds. Otherwise you can enable gnome-keyring (or another implementation of Secret Service).
