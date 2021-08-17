From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netcdf fails to build for aarch64
Date: Tue, 17 Aug 2021 17:46:32 +0000
Message-ID: <115788.c900506112@nixpkgs.nixlore.dev>
In-Reply-To: <115788@nixpkgs.nixlore.dev>
References: <115788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115788#issuecomment-900506112
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2: That's unfortunate. I'm not sure what the correct solution is. Some possibilities would be:

1. Downgrade hdf5. (Nixpkgs likes to keep up with the latest releases, so not ideal.)
2. Disable the failing test. (But are we just masking a bug?)
3. Just wait for upstream to fix (Not sure how long.)
4. Upgrade netcdf (https://github.com/Unidata/netcdf-c/issues/1938#issuecomment-768511994). (Not sure if this will work.)
