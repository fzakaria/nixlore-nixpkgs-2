From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix isabelle on darwin
Date: Thu, 23 Jun 2022 23:45:52 +0000
Message-ID: <178731.c1165017698@nixpkgs.nixlore.dev>
In-Reply-To: <178731@nixpkgs.nixlore.dev>
References: <178731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178731#issuecomment-1165017698
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out, it works without the sandbox. My guess is that it tries to run sw_vers.
