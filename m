From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add podgrab package and module
Date: Wed, 14 Apr 2021 17:37:13 +0000
Message-ID: <119443.c819695866@nixpkgs.nixlore.dev>
In-Reply-To: <119443@nixpkgs.nixlore.dev>
References: <119443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119443#issuecomment-819695866
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened an issue upstream about changing the webui's port, given that `8080` does not seem like the best choice for a default value... If the issues gets resolved I will update the module to be able to change the port.

Also, I wasn't sure how to test the basic authentication when `passwordFile` is set. If there is an easy solution, I'll add it to the tests.
