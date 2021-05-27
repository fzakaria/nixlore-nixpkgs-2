From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.25.0 -> 0.26.2
Date: Thu, 27 May 2021 12:50:41 +0000
Message-ID: <121606.c849607158@nixpkgs.nixlore.dev>
In-Reply-To: <121606@nixpkgs.nixlore.dev>
References: <121606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121606#issuecomment-849607158
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drewrisinger No, this is not related to pybind11. Some test failed while building `python38Packages.qiskit-aer` but that might just have been a flaky test cause I can't reproduce it now.
Please put `pybind11` in `nativeBuildInputs` again.
