From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: mangohud stopped working with soldier runtime beta
Date: Fri, 17 Feb 2023 14:29:34 +0000
Message-ID: <213366.c1434726973@nixpkgs.nixlore.dev>
In-Reply-To: <213366@nixpkgs.nixlore.dev>
References: <213366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213366#issuecomment-1434726973
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, that should do it. Perhaps we could even remove the libelf if it was only added on the assumption that it provides libelf.so.1.
