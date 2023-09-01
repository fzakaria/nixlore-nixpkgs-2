From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 01 Sep 2023 07:33:08 +0000
Message-ID: <251687.c1702304033@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#issuecomment-1702304033
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing to note: here's the report of the `/checkup` endpoint of my instance:

checkup report
This instance is running CryptPad 5.4.0.Page content was served by `"nginx"`.You appear to be using a firefox/gecko browser on UNIX to view this page.52 / 57 tests passed.Details found below<h5>This instance does not provide a valid `adminEmail` which can make it difficult to contact its adminstrator to report vulnerabilities or abusive content. This can be configured on your instance's admin panel. Use the provided `Flush cache'` button for this change to take effect for all users.</h5><table><tr><td>Test number</td><td>14</td></tr><tr><td>Returned value</td><td></td></tr></table><h5>This instance's encrypted support ticket functionality has not been enabled. This can make it difficult for its users to safely report issues that concern sensitive information. This can be configured via the admin panel's `Support` tab.</h5><table><tr><td>Test number</td><td>15</td></tr><tr><td>Returned value</td><td></td></tr></table><h5>This instance has not been configured to support web administration. This can be enabled by adding a registered user's public signing key to the `adminKeys` array in `cryptpad/config/config.js`. Changes to `cryptpad/config/config.js` will require a server restart in order for /api/config </api/config> to be updated.</h5><table><tr><td>Test number</td><td>16</td></tr><tr><td>Returned value</td><td>false</td></tr></table><h5>No terms of service were specified. This link will be included in the home page footer and 'About CryptPad' menu. It's advised that you either provide one or disable registration. See the relevant documentation <https://docs.cryptpad.org/en/admin_guide/customization.html#links-to-terms-of-service-privacy-policy-and-imprint-pages> about how to customize CryptPad's `terms` value.</h5><table><tr><td>Test number</td><td>37</td></tr><tr><td>Returned value</td><td></td></tr></table><h5>No privacy policy was specified. This link will be included in the home page footer and 'About CryptPad' menu. It's advised that you either provide one or disable registration. See the relevant documentation <https://docs.cryptpad.org/en/admin_guide/customization.html#links-to-terms-of-service-privacy-policy-and-imprint-pages> about how to customize CryptPad's `privacy` value.</h5><table><tr><td>Test number</td><td>39</td></tr><tr><td>Returned value</td><td></td></tr></table>
