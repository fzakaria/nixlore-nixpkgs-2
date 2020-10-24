From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: add glib-networking and gstreamer as dependancies (for environment variable)
Date: Sat, 24 Oct 2020 08:49:26 +0000
Message-ID: <101477.c715883120@nixpkgs.nixlore.dev>
In-Reply-To: <101477@nixpkgs.nixlore.dev>
References: <101477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101477#issuecomment-715883120
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a plasma extension written in QML2. I haven't spend a lot of time looking at this to see if I could dynamically load QT library or set environment variable, but it is clearly using only an interpreted, domain specific language. This language is QT specific.
