From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: 8.9 -> 9.2
Date: Thu, 19 Nov 2020 20:22:02 +0000
Message-ID: <101447.c730615240@nixpkgs.nixlore.dev>
In-Reply-To: <101447@nixpkgs.nixlore.dev>
References: <101447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101447#issuecomment-730615240
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@refnil Thank you for sharing your experiments! Your results are in fact informative.

> Then, I had to put back the line echo '# do nothing' > src/bin/sage-env-config to make sage compile at all. I saw you removed it in one of your commit. Is it because you intend the patch all the places that could call this file? Anyway, it was simpler to just create the file like before.

Sure, my intention was to use upstream's tooling so that we don't have to implement our own implementation of a similar mechanism but I am fine with leaving it anyway.

> Then, I had to add link to python3 inside the sage-with-env derivation since sage now expect $SAGE_LOCAL/bin/python3 to exist. Again, I don't know if we'd patch sage or add a link to python there.

I will check this point, as, patching the correct places would be better if possible.
