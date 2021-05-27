From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow 2.4 depends on h5py 2.10 but is packaged with h5py 3.2
Date: Thu, 27 May 2021 17:16:25 +0000
Message-ID: <124599.c849802920@nixpkgs.nixlore.dev>
In-Reply-To: <124599@nixpkgs.nixlore.dev>
References: <124599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124599#issuecomment-849802920
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The general issue is that we cannot have multiple versions of Python packages in nixpkgs (since multiple versions could then end up in the interpreter path). I think this is best resolved by updating Tensorflow in nixpkgs to 2.5.0.
