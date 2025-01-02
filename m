From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Thu, 02 Jan 2025 13:23:01 +0000
Message-ID: <242084.c2567768933@nixpkgs.nixlore.dev>
In-Reply-To: <242084@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#issuecomment-2567768933
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright. I've finally mustered up energy to try and wrap this up once more. I went through the whole history and discussion and consistently switched the terminology from backup to export and integrated all suggestions from @Atemu. Some suggestions were outdated by now. And I decided to stick with the pre/post script options.

I'm currently fighting that the paperless-ngx package doesn't want to build on master (failing on unit tests)...
