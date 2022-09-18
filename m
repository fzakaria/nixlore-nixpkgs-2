From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: usability improvements and cleanup
Date: Sun, 18 Sep 2022 00:39:37 +0000
Message-ID: <191718.c1250163698@nixpkgs.nixlore.dev>
In-Reply-To: <191718@nixpkgs.nixlore.dev>
References: <191718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718#issuecomment-1250163698
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing that would be nice is an top-level alias to `wrapType2`, something like `mkAppimagePackage` maybe? That would mean the user doesn't have to worry about different `wrapType` versions, and it also follows the naming convention our other builders use.
