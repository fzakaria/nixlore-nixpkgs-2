From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-horizon-client crashes upon attempting to connect
Date: Sun, 17 Jan 2021 06:48:14 +0000
Message-ID: <109312.c761743969@nixpkgs.nixlore.dev>
In-Reply-To: <109312@nixpkgs.nixlore.dev>
References: <109312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109312#issuecomment-761743969
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, yeah that is unfortunate. Firefox and Brave work, but Chromium does not. It appears that chromium depends on a newer version of libjpeg then vmware-view has bundled in (and exports with LD_LIBRARY_PATH). I'll play with it to see if there is an elegant solution. I can think of a couple inelegant solutions.
