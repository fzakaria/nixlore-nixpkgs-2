From: "mplanchard" <mplanchard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.streamLayeredImage produces wrong system paths
Date: Tue, 06 Jun 2023 02:02:43 +0000
Message-ID: <102962.c1577780171@nixpkgs.nixlore.dev>
In-Reply-To: <102962@nixpkgs.nixlore.dev>
References: <102962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102962#issuecomment-1577780171
X-GitHub-Login: mplanchard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@W1M0R thanks so much for adding your workaround above. It was very much a case of finding someone who had exactly the same problem as me. I'm impressed that you found the differential `pg_config` behavior despite what seems to be a clear symlink to the correct `pg_config`. 

It would certainly be nice if there were a documented "right" way to do this, even without whatever refactors are incoming. It's surprising to have what seems to be the "same" derivation that works perfectly well in a nix-shell not work in a docker image (outside of the usual permissions & other docker-relevant issues).
