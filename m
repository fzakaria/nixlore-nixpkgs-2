From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Not specifying ACME e-mail address produces vague error
Date: Fri, 05 May 2023 22:00:28 +0000
Message-ID: <230161.c1536828498@nixpkgs.nixlore.dev>
In-Reply-To: <230161@nixpkgs.nixlore.dev>
References: <230161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230161#issuecomment-1536828498
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the error there is incorrect either way; it speaks of `security.acme.email` but isn't that `security.acme.defaults.email` now?
