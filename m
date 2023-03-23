From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: ssm-agent installed by default on Amazon Images
Date: Thu, 23 Mar 2023 01:24:25 +0000
Message-ID: <222637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222637
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Feature Request

I believe that Nix should ship its EC2 images with Amazon Systems Manager Agent out of the box by default. All Amazon-provided AMIs including Amazon Linux and Ubuntu as well as their Windows images come with this agent which allows you to log into the instance without exposing port 22 or using an SSH key. I would argue that this is something that users might expect in AWS from an image and be surprised that it is not present.

This would make deploying and administering Nix on AWS easier and more secure for those familiar with this method of connecting, and it could be disabled via an Nix configuration if it is not desired on the instance.

### Relevant Links
* https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/amazon-image.nix
* https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/ssm-agent.nix
* https://docs.aws.amazon.com/systems-manager/latest/userguide/ssm-agent.html
* https://docs.aws.amazon.com/systems-manager/latest/userguide/ami-preinstalled-agent.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222637
