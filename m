From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: add missing libXdamage
Date: Mon, 26 Dec 2022 10:55:58 +0000
Message-ID: <207821.c1365083372@nixpkgs.nixlore.dev>
In-Reply-To: <207821@nixpkgs.nixlore.dev>
References: <207821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207821#issuecomment-1365083372
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is regressed in cd65dfa14cd2b0e665dd37595ded55b23f1e52cd because `libXdamage` is propagated by `mesa`.

Built MATE VM on https://github.com/bobby285271/nixpkgs/commits/mate-test:

https://user-images.githubusercontent.com/20080233/209540968-df6a772d-cbf9-4137-99dd-36d158b9cbfa.png
