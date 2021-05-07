From: "wakira" <wakira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mirakurun: access to smartcards denied by policykit
Date: Fri, 07 May 2021 16:32:56 +0000
Message-ID: <122039.c834600859@nixpkgs.nixlore.dev>
In-Reply-To: <122039@nixpkgs.nixlore.dev>
References: <122039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122039#issuecomment-834600859
X-GitHub-Login: wakira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@midchildan I have tested. #121246 was to fix another issue where policykit actions did not get registered at all.

In this case, actions are registered but authorizations are not given to the mirakurun user by default.
