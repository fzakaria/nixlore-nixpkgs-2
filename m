From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logic for configuring the WordPress service appears to be missing password-propagation to MySQL
Date: Wed, 02 Jun 2021 02:48:23 +0000
Message-ID: <125318.c852672114@nixpkgs.nixlore.dev>
In-Reply-To: <125318@nixpkgs.nixlore.dev>
References: <125318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125318#issuecomment-852672114
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intention of `createLocally` is to only work with socket authentication. Why would you use a comparatively insecure authentication method (password) when you could use a secure one (socket authentication)?
