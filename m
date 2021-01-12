From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc_multi build input ignored
Date: Tue, 12 Jan 2021 19:18:50 +0000
Message-ID: <107504.c758878629@nixpkgs.nixlore.dev>
In-Reply-To: <107504@nixpkgs.nixlore.dev>
References: <107504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107504#issuecomment-758878629
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.
A fix for my issue could be a check that `buildInputs` are not overridden by `stdenv` and a warning otherwise.
