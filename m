From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-qldb-shell: init at 2.0.0
Date: Tue, 15 Feb 2022 14:45:27 +0000
Message-ID: <149726.c1040357293@nixpkgs.nixlore.dev>
In-Reply-To: <149726@nixpkgs.nixlore.dev>
References: <149726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149726#issuecomment-1040357293
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I went for the same approach but named it package in order to be able to inherit it and I think it makes sense as well. I also moved out the pname and version, since I now have a let anyways.

Ah, fair enough. Using `let` here seems fine to me, inheriting `package` and not depending on the top-level attribute name sound like a good idea. 

I would personally say it'd be best to move `pname` and `version` back inside of the derivation, since nothing else uses it and that's a bit more consistent with the rest of nixpkgs. I don't think there's any guidelines on this though, so I think this is fine as well   :+1:
