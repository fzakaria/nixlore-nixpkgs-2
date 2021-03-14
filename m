From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpostal: 1.0.0 -> 1.1
Date: Sun, 14 Mar 2021 19:53:23 +0000
Message-ID: <116014.r611731529@nixpkgs.nixlore.dev>
In-Reply-To: <116014@nixpkgs.nixlore.dev>
References: <116014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116014#pullrequestreview-611731529
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. Had to set gdal's netcdfSupport to false (cdf is currently broken) to build osmscout-server (currently the only package which depends on libpostal), but having done that I confirmed that libpostal 1.1 builds and osmscout-server works with it.

Reviewed-by: Thra11 <Thra11@users.noreply.github.com>
