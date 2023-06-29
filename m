From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_2.cudatoolkit: init at 12.2.0
Date: Thu, 29 Jun 2023 08:27:22 +0000
Message-ID: <240457.c1612623549@nixpkgs.nixlore.dev>
In-Reply-To: <240457@nixpkgs.nixlore.dev>
References: <240457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240457#issuecomment-1612623549
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! This PR currently adds a run-file based `cudaPackages_12_2.cudatoolkit` (which we're trying to phase out) but not the redist packages like `cudaPackages_12_2.cuda_nvcc`.
We'd have to add the redist bit prior to merging at least because changing the default 12=12.1 to 12.2 effectively "removes" `cudaPackages_12.cuda_nvcc` that used to come from 12.0

(I'll follow up shortly with pointers on where to find the missing stuff)
