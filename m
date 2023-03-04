From: "undefined-moe" <undefined-moe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: 1.6.2 -> 1.8.0
Date: Sat, 04 Mar 2023 06:20:20 +0000
Message-ID: <219450.c1454531760@nixpkgs.nixlore.dev>
In-Reply-To: <219450@nixpkgs.nixlore.dev>
References: <219450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219450#issuecomment-1454531760
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://user-images.githubusercontent.com/29992205/222879571-ec59aa75-1dd7-4b4a-a61f-ea69257cdff0.png)
mongosh is using node-analytics, however if the telemetry server is unreachable, the whole mongosh process crashes.
It might be better to introduce a patch to remove this `throw`.
