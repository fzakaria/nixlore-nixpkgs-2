From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-dendrite: rename to dendrite
Date: Sat, 08 May 2021 08:36:46 +0000
Message-ID: <121785.c835212034@nixpkgs.nixlore.dev>
In-Reply-To: <121785@nixpkgs.nixlore.dev>
References: <121785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121785#issuecomment-835212034
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's fair to say there's already a consensus on the naming convention, it's only packaged in 7 repos (1 being AUR, 2 being alpine, and one being nixpkgs) and none of the more "mainstream" distros. `Matrix-synapse` was the convention for `synapse` on most distros that haven't packaged dendrite yet https://repology.org/project/matrix-synapse/versions. It could very well be the case that when debian and fedora package `dendrite`, the official name will be `matrix-dendrite` to match matrix-synapse (as what I did in the original PR)

![image](https://user-images.githubusercontent.com/13316262/117532661-72761680-af9d-11eb-9fe8-4b7cd56b2737.png)
![image](https://user-images.githubusercontent.com/13316262/117532745-fa5c2080-af9d-11eb-8c03-b0cec1a88912.png)
