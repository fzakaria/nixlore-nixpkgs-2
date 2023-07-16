From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: inadyn
Date: Sun, 16 Jul 2023 09:00:52 +0000
Message-ID: <242330.c1637029304@nixpkgs.nixlore.dev>
In-Reply-To: <242330@nixpkgs.nixlore.dev>
References: <242330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242330#issuecomment-1637029304
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first step is fixing inadyn itself, since it currently won't start due to a wrongly configured `localstatedir`, see #243785.
