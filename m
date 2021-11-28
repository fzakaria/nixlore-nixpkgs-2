From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.hostFiles not working
Date: Sun, 28 Nov 2021 10:27:27 +0000
Message-ID: <147589.c981059922@nixpkgs.nixlore.dev>
In-Reply-To: <147589@nixpkgs.nixlore.dev>
References: <147589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147589#issuecomment-981059922
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin wouldn't that make a string and not include the file in the store?
As it stands, the files does get included in the store because `cat /nix/store/1dmmrmi6yncn4j2ymmqziag8fflq8jiw-source/mvn.hosts` succeds without problems.
