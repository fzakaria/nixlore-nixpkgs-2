From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.4
Date: Mon, 28 Aug 2023 11:47:09 +0000
Message-ID: <251795.c1695553643@nixpkgs.nixlore.dev>
In-Reply-To: <251795@nixpkgs.nixlore.dev>
References: <251795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251795#issuecomment-1695553643
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it's required for it to work properly, I don't see why we shouldn't add it to the derivation though other people may disagree

Sure, that makes sense. Could you please point me to an example which adds a dependency for runtime, I am learning how to package, and my guess is we should do a `nativeBuildInput`.
Would that be the correct thing to do ?
@PassiveLemon
