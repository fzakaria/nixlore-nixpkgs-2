From: "Kid0h" <Kid0h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: overwatch 2 - Nvidia X Error: Overflow with BadValue (MIT-SHM).
Date: Sat, 15 Oct 2022 15:38:05 +0000
Message-ID: <195126.c1279768843@nixpkgs.nixlore.dev>
In-Reply-To: <195126@nixpkgs.nixlore.dev>
References: <195126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195126#issuecomment-1279768843
X-GitHub-Login: Kid0h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have a path we can explore, basically this problem only occurs in `wine-tkg-staging` (not just `wine-staging`) **AND** it starts only in `wine-tkg-staging` **v7.7** - that means that somewhere in the commits between v7.6 and v.7.7 there is a change that causes this issue (in Caffe it's after 7.7, so it might be on a slightly different commit or something).
