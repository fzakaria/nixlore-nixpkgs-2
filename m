From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: 2.9.3 -> 3.0.1
Date: Sat, 04 Sep 2021 04:18:39 +0000
Message-ID: <136442.c912904233@nixpkgs.nixlore.dev>
In-Reply-To: <136442@nixpkgs.nixlore.dev>
References: <136442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136442#issuecomment-912904233
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Idk how to debug this yet

I think you need to just specify path to the library in dlopen call with substituteInPlace
