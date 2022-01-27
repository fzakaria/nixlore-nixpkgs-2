From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] backport go 1.16.13 to stable to fix CVE-2021-44716 (old)
Date: Thu, 27 Jan 2022 02:16:26 +0000
Message-ID: <156935.c1022781054@nixpkgs.nixlore.dev>
In-Reply-To: <156935@nixpkgs.nixlore.dev>
References: <156935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156935#issuecomment-1022781054
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should go to `staging-next-21.11` to limit rebuilds. cc @vcunat 

Also the previous version bumps should be cherry picked individually.

`1.16.9->1.16.10`: cc8cade9bab34326e9c191782718ae4bf9b3867d
`1.16.10->1.16.11`: 2100043ba9c5d173c7b2213e3ef7ca6c693f35e9
`1.16.11->1.16.12`: 5d33b5183b2efa38002cf3eff5ff8b352cfa5c19
`1.16.12->1.16.13`: d50b6bff8956e674ff4091f2ff27e965c078b215
