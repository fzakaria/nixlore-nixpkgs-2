From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam incorrectly inherits VK_ICD_FILENAMES
Date: Thu, 10 Jun 2021 02:58:18 +0000
Message-ID: <126428.c858241399@nixpkgs.nixlore.dev>
In-Reply-To: <126428@nixpkgs.nixlore.dev>
References: <126428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126428#issuecomment-858241399
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've made a pr (https://github.com/NixOS/nixpkgs/pull/126435) that does two things: 1) naively reorder VK_ICD_FILENAMES, and  2) makes it so whatever the user defined as config.hardware.nvidia.package is used for vulkan. (1) should solve this issue, and (2) is tangentially related.
