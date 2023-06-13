From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUDA-Team: reduce source build time and binary size significantly
Date: Tue, 13 Jun 2023 03:06:40 +0000
Message-ID: <232426.c1588453837@nixpkgs.nixlore.dev>
In-Reply-To: <232426@nixpkgs.nixlore.dev>
References: <232426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232426#issuecomment-1588453837
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional supporting infrastructure which would be nice:

- track statistics about ELFs (dt_needed, run paths, etc.)
- track closure size
- track build time

@SomeoneSerge I believe you had mentioned possibly getting some of this information from a Hercules CI instance?
