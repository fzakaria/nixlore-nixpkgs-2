From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: step-ca: access to keys
Date: Tue, 14 Dec 2021 19:23:45 +0000
Message-ID: <150719.c993904211@nixpkgs.nixlore.dev>
In-Reply-To: <150719@nixpkgs.nixlore.dev>
References: <150719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150719#issuecomment-993904211
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It seems like though this is not super easy to fix as the `$CREDENTIALS_DIRECTORY` variable is not known for the configuration file
> 
> Small temp fix?:
> 
> ```
> DynamicUser = false;
> ```

I think then we would need to create a user and I don't know how good it is to create users without a set id. I think there was a reason why we usually don't do that. Edit: I think because then if the service gets deleted at some point a new user creation could get that id and read the services files?
