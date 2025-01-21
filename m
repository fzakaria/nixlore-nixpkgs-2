From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: supabase
Date: Tue, 21 Jan 2025 22:41:14 +0000
Message-ID: <159878.c2605887871@nixpkgs.nixlore.dev>
In-Reply-To: <159878@nixpkgs.nixlore.dev>
References: <159878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159878#issuecomment-2605887871
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should package all services listed here: https://supabase.com/docs/guides/self-hosting/docker#architecture

And then make NixOS modules for each of them, maybe with an additional `services.supabase` modules that enables all the other ones with coherent configurations.

The docker-compose is a good starting point for such modules: https://github.com/supabase/supabase/blob/master/docker/docker-compose.yml

That's a big task, but it would so cool to have a one-liner for Supabase on NixOS!
