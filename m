From: "sjdwhiting" <sjdwhiting@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Wed, 17 Apr 2024 18:06:07 +0000
Message-ID: <230623.c2061909655@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2061909655
X-GitHub-Login: sjdwhiting
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First off great work, I'm working on playing catch up today. I need to get a manager up and running still. 

As for the variables, those should ultimately be declared in the service I think and then passed in somehow. Not sure how to make that happen at the moment. But then if you wanted to change the agents configuration, you would be modifying it in your configuration.nix or flake.nix. Something like this which was posted up near the beginning of this thread:

```{
services.wazuh = {
   type = "agent";
   manager = "10.10.13.37";
};
}```
