From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sslyze: downgrade cryptography to 2.9
Date: Sat, 19 Sep 2020 02:12:43 +0000
Message-ID: <98255.c695150684@nixpkgs.nixlore.dev>
In-Reply-To: <98255@nixpkgs.nixlore.dev>
References: <98255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98255#issuecomment-695150684
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still references the wrong cryptography_vectors package. Aaaand infinite recursion. I'm out.
