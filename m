From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: rename http(s)Port to http(s)Address
Date: Mon, 14 Mar 2022 11:44:27 +0000
Message-ID: <163772.c1066686720@nixpkgs.nixlore.dev>
In-Reply-To: <163772@nixpkgs.nixlore.dev>
References: <163772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163772#issuecomment-1066686720
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`http(s)Address` the name itself should be clean enough, and the default value is visible in the generated document as a hint. For backward compatibility, we may keep `http(s)Port` and default `http(s)Address` to that, but that would make the module a lot messier.
