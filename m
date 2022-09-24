From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix rabbitmq config decryption
Date: Sat, 24 Sep 2022 11:24:54 +0000
Message-ID: <192620.c1256945987@nixpkgs.nixlore.dev>
In-Reply-To: <192620@nixpkgs.nixlore.dev>
References: <192620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192620#issuecomment-1256945987
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The RabbitMQ docs aren't explicit about the openssl dependency, but their Docker stuff is, and it's all OpenSSL 1.1. I agree.
