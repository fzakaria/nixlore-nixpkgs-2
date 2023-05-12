From: "ketzacoatl" <ketzacoatl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-utils: Fix shebang not being patched
Date: Fri, 12 May 2023 14:12:28 +0000
Message-ID: <228881.c1545813617@nixpkgs.nixlore.dev>
In-Reply-To: <228881@nixpkgs.nixlore.dev>
References: <228881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228881#issuecomment-1545813617
X-GitHub-Login: ketzacoatl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That works for me in my test on EC2!
```
# ec2-metadata                                                       
ami-id: ami-047cc9c74e042f8c9                    
ami-launch-index: 0                                                                                  
ami-manifest-path: (unknown)                      
ancestor-ami-ids: not available
block-device-mapping:                          
         ami: xvda
...
```
