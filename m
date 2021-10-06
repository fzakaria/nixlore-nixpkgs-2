From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxd: Unable to create a virtual machine
Date: Wed, 06 Oct 2021 04:44:23 +0000
Message-ID: <140431.c935439387@nixpkgs.nixlore.dev>
In-Reply-To: <140431@nixpkgs.nixlore.dev>
References: <140431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140431#issuecomment-935439387
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin Now it's taking way longer for the error message to appear:

```
DBUG[10-05|22:32:24] Got response struct from LXD
DBUG[10-05|22:32:24]
	{
		"id": "48ba40f0-fc60-46c4-9fa1-f657a884c3e8",
		"class": "task",
		"description": "Creating instance",
		"created_at": "2021-10-05T22:32:24.038155887-06:00",
		"updated_at": "2021-10-05T22:32:24.038155887-06:00",
		"status": "Running",
		"status_code": 103,
		"resources": {
			"instances": [
				"/1.0/instances/ubuntu-vm"
			]
		},
		"metadata": null,
		"may_cancel": false,
		"err": "",
		"location": "none"
	}
Error: Failed instance creation: Failed creating instance record: Instance type "virtual-machine" is not supported on this server
```
