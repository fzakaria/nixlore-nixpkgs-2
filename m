From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-synapse: 1.39.0 -> 1.40.0
Date: Thu, 12 Aug 2021 09:31:44 +0000
Message-ID: <132559.r728383480@nixpkgs.nixlore.dev>
In-Reply-To: <132559@nixpkgs.nixlore.dev>
References: <132559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132559#pullrequestreview-728383480
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The current PYTHONPATH-hack seems wrong to me since the module injects another PYTHONPATH which contains additional plugins. In my case this e.g. breaks the LDAP integration which I enabled via `plugins = [ config.services.matrix-synapse.package.plugins.matrix-synapse-ldap3 ];`
