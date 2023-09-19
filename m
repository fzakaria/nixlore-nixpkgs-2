From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-17
Date: Tue, 19 Sep 2023 07:34:13 +0000
Message-ID: <255658.c1724978814@nixpkgs.nixlore.dev>
In-Reply-To: <255658@nixpkgs.nixlore.dev>
References: <255658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255658#issuecomment-1724978814
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] `protobuf` segfaults in a test on `*-darwin`.   Hydra reproduced it 6/6 (summed over the two platforms).  But I tried on an older native x86_64-darwin and it passed 🤷🏽 
  https://hydra.nixos.org/build/235677717/nixlog/4/tail
  OfBorg succeeded for both when it was being updated in PR #253993
  
  Workaround: 8ef0db39e552f4405c407d1be6ee34cb40251f23 b9f372ba3b71185386aef37d6974ff27fb338e21  83ab82d09a92d9ccad5e7f2ed73a4e46b7c675fd
