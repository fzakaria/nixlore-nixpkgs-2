From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openjdk{11,12,13,14}: disable JavaFX by default
Date: Thu, 01 Dec 2022 23:49:20 +0000
Message-ID: <203958.c1334588982@nixpkgs.nixlore.dev>
In-Reply-To: <203958@nixpkgs.nixlore.dev>
References: <203958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203958#issuecomment-1334588982
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's my understanding that Python 2 is used to build the JavaFX web component, which is based on WebKit. If it's true that the rest of JavaFX doesn't depend on Python 2, then perhaps it's better to disable the web component by default.
