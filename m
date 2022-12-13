From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modules, types: A type modifier that requires explicit ordering
Date: Tue, 13 Dec 2022 11:36:27 +0000
Message-ID: <147052.c1348313763@nixpkgs.nixlore.dev>
In-Reply-To: <147052@nixpkgs.nixlore.dev>
References: <147052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147052#issuecomment-1348313763
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could take inspiration from the dag options implemented in home-manager ?
Relevant PR adding `types.orderOf`, similar to HM's dag: #97392

There could be a variant that forbid 'put this anywhere' and enforce sections names / ordering?
