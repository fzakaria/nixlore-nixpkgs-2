From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: init at 2006
Date: Tue, 01 Sep 2020 23:33:45 +0000
Message-ID: <96849.c685187804@nixpkgs.nixlore.dev>
In-Reply-To: <96849@nixpkgs.nixlore.dev>
References: <96849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96849#issuecomment-685187804
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, when I tested this on Ubuntu, the client also exited after launching the browser, so I'm thinking this is intended behavior. I pushed the fix that makes firefox run properly, but beyond that I cannot test or debug the login process, as I do not have access to any SAML-enabled horizon environment. Can you see what happens now?
