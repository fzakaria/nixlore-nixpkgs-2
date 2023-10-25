From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Wed, 25 Oct 2023 07:17:37 +0000
Message-ID: <122608.c1778658478@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#issuecomment-1778658478
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@utdemir 

> * Instead of using heterogeneous collections and objects we don't know their type of and having to write generic functions that do type inspection like `as_list` or `flatten`, we can try to get objects to have a certain shape.

Could you please provide some concrete examples? `as_list`'s purpose is to coerce a value into a list, and where it's used the shape that is needed is a list. I am not sure how "shape" I should replace a list with if the list is the correct data structure for the task at hand
